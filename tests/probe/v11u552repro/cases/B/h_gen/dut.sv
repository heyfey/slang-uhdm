parameter bit [31:0] TCM = 'hFFFF0000;
module l0 #(parameter P0 = 0) (output logic [31:0] o); assign o = P0; endmodule
module top(output logic [31:0] o);
  if (1) begin : g
    l0 #(.P0(TCM)) u(.o(o));
  end
endmodule
