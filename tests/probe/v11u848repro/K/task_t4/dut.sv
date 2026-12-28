// v848 grid K (kinds x texts parseName still threw on): kind task, escaped name \a#(=)
module top(input logic i, output logic o);
  task automatic \a#(=) (output logic a, input logic b);
    a = b;
  endtask
  always_comb \a#(=) (o, i);
endmodule
