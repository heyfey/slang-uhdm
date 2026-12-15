module top ();
  if (1) begin : g
    typedef int T;
    virtual class C;
      pure virtual function void f(T a);
    endclass
  end
endmodule
