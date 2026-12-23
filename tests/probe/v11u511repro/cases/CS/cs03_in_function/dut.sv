module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic logic [7:0] f(u t);
    case (t) matches
      tagged a .v: return {4'd0, v};
      tagged b .w: return w;
    endcase
    return 8'd0;
  endfunction
  u x; logic [7:0] y;
  assign y = f(x);
endmodule
