module child(input logic a, output logic y); assign y = a; endmodule
module dut (input logic a, output logic [1:0] y);
  child c1[2](a, );
  assign y = '0;
endmodule
