class C #(parameter W = 4'h4);
  logic [W-1:0] x;
endclass
module mid #(parameter Q = 4'h4) ();
  child #(.W(Q * 2)) c();
endmodule
module child #(parameter W = 4'h4) ();
endmodule
module top;
  function automatic logic [3:0] f(input int a); return a[3:0]; endfunction
  child #(.W(f(3))) u();
endmodule
