module sub;
  interface class Ig;
  endclass
  if (1) begin : g
    class Cg implements Ig;
    endclass
  end
endmodule
module top;
  sub a();
  sub b();
endmodule
