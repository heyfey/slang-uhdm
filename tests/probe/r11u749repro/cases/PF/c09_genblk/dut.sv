module top ();
  for (genvar i = 0; i < 3; i++) begin : g
    virtual class C;
      typedef int int_t;
      pure virtual function void f(int_t v);
    endclass
  end
endmodule
