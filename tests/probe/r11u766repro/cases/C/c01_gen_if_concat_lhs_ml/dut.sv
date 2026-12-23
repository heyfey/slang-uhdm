module top #(parameter bit Lockstep = 1'b1) (input logic [3:0] x, output logic [3:0] o);
  if (Lockstep) begin : gen_ls
    logic [1:0] a_local;
    logic [1:0] b_local;
    assign {
      a_local,
      b_local
    } = x;
    assign o = {b_local, a_local};
  end else begin : gen_nols
    assign o = x;
  end
endmodule
