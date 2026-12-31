module top(output [15:0] o);
  class C #(parameter [15:0] P = "ab");
    function int f(); return P; endfunction
  endclass
  C c = new;
  assign o = c.f();
endmodule
