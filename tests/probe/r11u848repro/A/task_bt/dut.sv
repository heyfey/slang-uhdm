// task 848 grid A: kind task, escaped name \`x
module top(input logic i, output logic o);
  task automatic \`x (output logic a, input logic b);
    a = b;
  endtask
  always_comb \`x (o, i);
endmodule
