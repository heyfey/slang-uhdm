interface ifc #(parameter W = 1);
endinterface
class c #(int P = 1);
  function virtual ifc #(P) f();
  endfunction
endclass
module top;
  c #(1) a;
  c #(2) b;
endmodule
