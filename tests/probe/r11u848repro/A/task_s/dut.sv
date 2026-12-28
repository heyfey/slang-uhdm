// task 848 grid A: kind task, escaped name \$10
module top(input logic i, output logic o);
  task automatic \$10 (output logic a, input logic b);
    a = b;
  endtask
  always_comb \$10 (o, i);
endmodule
