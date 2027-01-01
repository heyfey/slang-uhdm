interface ifc;
  logic a, b;
  sub u(.a(a));
  initial begin
    b = u.s;
  end
endinterface

module top;
  ifc i();
endmodule
