class C;
  rand bit [7:0] v;
  constraint k { v dist {[8'd100 +/- 8'd5] := 1}; }
endclass
module top;
  C c;
endmodule
