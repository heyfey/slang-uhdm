module m(input clock);
logic [2:0] c;
for (genvar i = 0; i < 3; i++) begin : g
  property p(x);
    logic'(x);
  endproperty
  a: assert property (@(posedge clock) p(c[i]));
end
endmodule
