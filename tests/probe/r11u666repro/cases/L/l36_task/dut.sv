module dut(input logic a, b, output logic z);
  logic q;
  task automatic t(input logic x);
    lbl: if (x) q = b; else q = a;
  endtask
  initial t(a);
endmodule
