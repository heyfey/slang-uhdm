// task 848 grid A: kind task, escaped name \a::b
module top(input logic i, output logic o);
  task automatic \a::b (output logic a, input logic b);
    a = b;
  endtask
  always_comb \a::b (o, i);
endmodule
