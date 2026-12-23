interface class A; pure virtual function int get(); endclass
interface ifc;
  class k implements A;
    virtual function int get(); return 1; endfunction
  endclass
endinterface
program prg;
  class k2 implements A;
    virtual function int get(); return 2; endfunction
  endclass
  k2 o;
endprogram
module top; ifc f(); prg p(); endmodule
