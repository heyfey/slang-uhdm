// control of uv01: bare
logic [5:0] uv;
module dut(input logic [5:0] a, output logic [5:0] z);
  assign z = a ^ uv;
endmodule
