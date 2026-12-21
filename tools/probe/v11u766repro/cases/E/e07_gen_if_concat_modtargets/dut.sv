module top #(parameter bit Ls = 1'b1) (input logic [3:0] x, output logic [3:0] o);
  logic [1:0] a_m;
  logic [1:0] b_m;
  if (Ls) begin : gen_ls
    assign {a_m, b_m} = x;
  end else begin : gen_nols
    assign {b_m, a_m} = x;
  end
  assign o = {b_m, a_m};
endmodule
