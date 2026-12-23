interface fif #(parameter int K = 1) ();
  logic valid;
  modport receiver (input valid);
endinterface
module rt #(parameter int K = 1) (fif.receiver in_if, output logic o);
  assign o = in_if.valid;
endmodule
module dut (input logic v, output logic o);
  fif #(.K(2)) f();
  assign f.valid = v;
  rt #(.K(2)) u (f, o);
endmodule
