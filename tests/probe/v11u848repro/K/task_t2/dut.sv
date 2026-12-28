// v848 grid K (kinds x texts parseName still threw on): kind task, escaped name \\
module top(input logic i, output logic o);
  task automatic \\ (output logic a, input logic b);
    a = b;
  endtask
  always_comb \\ (o, i);
endmodule
