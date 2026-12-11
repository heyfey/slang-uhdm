module top(input logic a, output logic o);
  task automatic t(input signed b, output signed c);
    c = b;
  endtask
  always_comb t(a, o);
endmodule
