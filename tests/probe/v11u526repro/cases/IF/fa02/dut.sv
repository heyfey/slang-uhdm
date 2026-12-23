// member select: unpacked index then a packed bit / packed part-select
interface ifc; logic [7:0] d [2]; logic [3:0] y; modport r(input d, output y); endinterface
module rd(ifc.r p);
  always_comb begin
    p.y = '0;
    for (int w = 0; w < 2; w++) begin
      p.y[0] = p.y[0] ^ p.d[w][3];
      p.y[3:1] = p.d[w][7:5];
    end
  end
endmodule
module top(input logic [7:0] a, output logic [3:0] y);
  ifc i(); rd r(.p(i.r));
  assign i.d[0] = a; assign i.d[1] = ~a;
  assign y = i.y;
endmodule
