class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) _c;
typedef B#(4) \a+b ;
module top;
  _c u;
  \a+b  v;
endmodule
