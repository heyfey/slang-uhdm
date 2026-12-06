package p;
class c;
  int qq[$][$];
  int r;
  virtual function int f(int j, int k);
    for (int i = 0; i < 2; i++) begin
      begin int a; a++; end
      begin int b; b--; end
    end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
