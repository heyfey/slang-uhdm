// task 848 grid A: kind task, escaped name \9num
module top(input logic i, output logic o);
  task automatic \9num (output logic a, input logic b);
    a = b;
  endtask
  always_comb \9num (o, i);
endmodule
