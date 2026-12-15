class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) Y;
typedef B#(32) X;
