virtual class C #(parameter type T = logic);
  static function f(input n);
    return 0;
  endfunction
endclass

module top(output logic a);
  assign a = C#(logic)::f(0);
endmodule
