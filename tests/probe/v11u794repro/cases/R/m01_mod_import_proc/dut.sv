package p;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
module hold;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
module top;
  hold h();
endmodule
