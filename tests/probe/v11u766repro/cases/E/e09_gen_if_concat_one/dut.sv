module top #(parameter bit Ls = 1'b1) (input logic [3:0] x, output logic [3:0] o);
  if (Ls) begin : gen_ls
    logic [3:0] a_local;
    assign {a_local} = x;
    assign o = a_local;
  end else begin : gen_nols
    assign o = x;
  end
endmodule
