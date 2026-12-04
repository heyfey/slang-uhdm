module sub #(parameter logic [3:0] K = 4'hA) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & K;
  end
endmodule
module dut (input logic [3:0] m [2], output logic [3:0] o [2], output logic [3:0] p [2]);
  sub #(.K(4'h3)) u0 (.m, .o);
  sub #(.K(4'b0110)) u1 (.m, .o(p));
endmodule
