// task 848 grid A: kind task, escaped name \a[0]
module top(input logic i, output logic o);
  task automatic \a[0] (output logic a, input logic b);
    a = b;
  endtask
  always_comb \a[0] (o, i);
endmodule
