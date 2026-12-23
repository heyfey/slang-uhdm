typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
module m #(parameter int K = 2) (input bk_t x, input logic [1:0] k, output logic [5:0] y);
  case (K)
    2: begin : gc
      assign y = x.ent[k+1].lo[5:0];
    end
    default: begin : gd
      assign y = 6'd0;
    end
  endcase
endmodule
module dut (input bk_t x, input logic [1:0] k, output logic [5:0] y);
  m u (.*);
endmodule
