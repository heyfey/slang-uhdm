module top ();
  for (genvar i = 0; i < 3; i++) begin : g
    virtual class C;
      typedef logic [3:0] T;
      pure virtual function void f(T a);
    endclass
  end
endmodule
