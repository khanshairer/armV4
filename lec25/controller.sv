`include "defs.sv"

module controller(
    output alu_ctl_t   op,
    output shift_amt_t sh,
    output reg_sel_t   d, n, m,
    output logic       dw,
    output logic       done,
    input  logic       cn, cz, cc, cv,
    input  logic       clk, reset
);

    typedef enum logic [1:0] { S0, S1, S2, SDONE } state_t;
    state_t st, st_next;

    localparam reg_sel_t R0 = 3'd0;
    localparam reg_sel_t R1 = 3'd1;
    localparam reg_sel_t R2 = 3'd2;
    localparam reg_sel_t R3 = 3'd3;

    task automatic ctrl(
        input alu_ctl_t   alu,
        input shift_amt_t amt,
        input reg_sel_t   rd,
        input reg_sel_t   rn,
        input reg_sel_t   rm,
        input logic       w
    );
        op = alu;
        sh = amt;
        d  = rd;
        n  = rn;
        m  = rm;
        dw = w;
    endtask

    always_comb begin
        ctrl(OP_ADD, '0, R0, R0, R0, 1'b0);
        done    = 1'b0;
        st_next = st;

        case (st)
            S0: begin
                ctrl(OP_SUB, '0, R1, R1, R2, 1'b1);
                st_next = S1;
            end

            S1: begin
                ctrl(OP_B_PAS, '0, R0, R0, R1, 1'b0);
                if (cn)
                    st_next = SDONE;
                else
                    st_next = S2;
            end

            S2: begin
                ctrl(OP_ADD, '0, R0, R0, R3, 1'b1);
                st_next = S0;
            end

            SDONE: begin
                ctrl(OP_B_PAS, '0, R0, R0, R0, 1'b0);
                done = 1'b1;
            end
        endcase
    end

    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            st <= S0;
        else
            st <= st_next;
    end
endmodule
