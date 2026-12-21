module top #(parameter bit Ls = 1'b1) (input logic [3:0] x, output logic [3:0] o);
  for (genvar k = 0; k < 2; k++) begin : gen_ls
    logic a_local;
    logic b_local;
    assign {a_local, b_local} = x[2*k+1:2*k];
    assign o[2*k+1:2*k] = {b_local, a_local};
  end
endmodule
