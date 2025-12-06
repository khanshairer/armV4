
module main;
    reg16_t out;
    logic cn, cz, cc, cv;
    alu_ctl_t op;
    shift_amt_t sh;
    reg_sel_t d, n, m;
    logic dw, done, reset, clk;
    logic pass_fail = 1;

    controller CTL(op, sh, d, n, m, dw, done, cn, cz, cc, cv, clk, reset);
    armish_datapath DP( out, cn, cz, cc, cv, op, sh, d, n, m, dw, clk, reset);

    task clock_cycle;
        clk = 0; #5; clk = 1; #5;
    endtask

    task display_state;
        $display("T=%04d st=S%d out=%x op=%5s sh=%3d NZCV=%4b Rn=%x Rm=%x sh_out=%x",
            $time, CTL.st, out, op_str(op), sh,
            {cn, cz, cc, cv}, DP.Rn, DP.Rm, DP.sh_out);
    endtask

    function reg16_t div7( reg16_t a );
        div7 = a / 7;
    endfunction

    task div7_test( input reg16_t a, integer max_cycles );
        reg16_t res;

        $display( "testing div7(%0d)", a );
        reset = 1;
        clock_cycle;
        reset = 0;
        DP.rf.R[0] = 0;  // result set to 0
        DP.rf.R[1] = a;  // a
        DP.rf.R[2] = 7;  // divisor 7
        DP.rf.R[3] = 1;  // constant 1
        display_state;
        while ( max_cycles > 0 && !done ) begin
            clock_cycle;
            display_state;
            $display( "R[0]=%0d R[1]=%0d", DP.rf.R[0], DP.rf.R[1]);
            max_cycles = max_cycles - 1;
        end
        if ( !done ) begin
            pass_fail = 0;
            $display("The simulation did not finish correctly");
        end
        else begin
            res = div7(a);
            if ( DP.rf.R[0] !== res ) begin
                pass_fail = 0;
                $display("Error R[0] should be %0d", res);
            end
        end
    endtask

    initial begin
        div7_test( 14, 20 ); // maximum cycles is 20 
        div7_test( 20, 20 ); // maximum cycles is 20
        div7_test( 22, 20 ); // maximum cycles is 20
        if ( pass_fail )
            $display("\n\nTest passed");
        else
            $display("\n\nTest failed");
        $finish;
    end

   initial begin
        #2000 $finish;
        $display("Took too long.");
        $display("\n\nTest failed");
    end

endmodule