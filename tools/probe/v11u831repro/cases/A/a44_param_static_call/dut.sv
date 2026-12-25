class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

class R #(type T = int);
  static function int get();
    begin
      W #(T) w;
    end
    return 1;
  endfunction
endclass

module top(output int o);
  initial o = R #(int)::get();
endmodule
