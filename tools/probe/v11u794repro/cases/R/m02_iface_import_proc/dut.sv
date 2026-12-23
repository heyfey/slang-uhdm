package p;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
interface hold;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endinterface
module top;
  hold h();
endmodule
