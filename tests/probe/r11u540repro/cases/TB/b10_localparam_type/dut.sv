module inner (input logic [7:0] d, output logic [7:0] w);
  localparam type T = logic [5:0];
  assign w = $bits(T);
endmodule
module dut(input logic [7:0] d, output logic [7:0] w);
  inner i1 (.d(d), .w(w));
endmodule
