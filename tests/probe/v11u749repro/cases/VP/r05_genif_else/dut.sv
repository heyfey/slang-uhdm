module top #(parameter P = 1) ();
  if (P) begin : g
    virtual class C;
      typedef int T;
      pure virtual function void f(T a);
    endclass
  end else begin : h
    virtual class C;
      typedef logic [1:0] T;
      pure virtual function void f(T a);
    endclass
  end
endmodule
