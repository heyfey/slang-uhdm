// task 848 grid A: kind task, escaped name \int
module top(input logic i, output logic o);
  task automatic \int (output logic a, input logic b);
    a = b;
  endtask
  always_comb \int (o, i);
endmodule
