package p;
  parameter logic [3:0] A [2] = '{4'h1, 4'h2};
endpackage
module dut(output logic [3:0] y);
  localparam logic [3:0] L [2] = p::A;
  assign y = L[0] ^ L[1];
endmodule
