module leaf(output logic o);
  interface class ic #(type T = int);
    pure virtual function T get();
  endclass
  assign o = 1'b0;
endmodule
module top(output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u(.o(o[i]));
  end
endmodule
