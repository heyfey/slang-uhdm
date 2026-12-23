package p;
  int pv;
  function automatic void pf();
    process q;
    q = process::self();
  endfunction
  class cfg #(type T = int);
    static function void set(T v);
    endfunction
  endclass
endpackage
module child(input logic a);
endmodule
module hdl_top;
  wire BUS;
  child u(.a(BUS));
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
