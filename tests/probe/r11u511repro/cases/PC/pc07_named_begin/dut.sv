// § patternCaseItems511
module top();
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  u_t t;
  int x;
  initial case (t) matches
    tagged a .v : begin : blk x = v; end
    tagged b .w : x = w;
  endcase
endmodule
