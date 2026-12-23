module top ();
  typedef int T;
  if (1) begin : g
    virtual class C;
      pure virtual function void f(T a);
    endclass
  end
endmodule
