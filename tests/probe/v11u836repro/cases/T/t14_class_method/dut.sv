module top;
  class C;
    (* k = "v" *) function int f();
      return 1;
    endfunction
  endclass
  initial begin
    C c = new;
    $display(c.f());
  end
endmodule
