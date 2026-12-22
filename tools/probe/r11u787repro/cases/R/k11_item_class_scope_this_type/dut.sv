package p;
  class cfg;
    typedef cfg this_type;
    static function void set(int x);
    endfunction
  endclass
  class other;
    typedef other this_type;
  endclass
endpackage
module hdl_top;
  initial begin
    import p::cfg;
    cfg::set(1);
  end
endmodule
