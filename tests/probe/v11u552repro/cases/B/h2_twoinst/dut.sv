parameter bit [31:0] TCM = 'hFFFF0000;
parameter bit [31:0] TCM2 = 32'h0000FFFF;
module l0 #(parameter P0 = 0) (output logic [31:0] o); assign o = P0; endmodule
module top(output logic [31:0] o, output logic [31:0] o2);
  l0 #(.P0(TCM)) u(.o(o));
  l0 #(.P0(TCM2)) v(.o(o2));
endmodule
