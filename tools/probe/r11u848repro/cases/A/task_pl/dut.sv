// task 848 grid A: kind task, escaped name \abc
module top(input logic i, output logic o);
  task automatic \abc (output logic a, input logic b);
    a = b;
  endtask
  always_comb \abc (o, i);
endmodule
