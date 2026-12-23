module top #(parameter bit Ls = 1'b1) (input logic [3:0] x, output logic [3:0] o);
  if (Ls) begin : gen_ls
    logic [1:0] a_local;
    logic b_local;
    logic c_local;
    assign {a_local, {b_local, c_local}} = x;
    assign o = {c_local, b_local, a_local};
  end else begin : gen_nols
    assign o = x;
  end
endmodule
