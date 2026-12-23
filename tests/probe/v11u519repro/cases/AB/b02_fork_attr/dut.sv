module dut(input logic a, b, output logic y, z);
  initial (* par *) fork
    y = a;
    z = b;
  join
endmodule
