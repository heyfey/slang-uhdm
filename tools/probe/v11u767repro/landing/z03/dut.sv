`define MSG(ID, TXT, V) \
  begin \
    $display("%s %s %0d", ID, TXT, V); \
  end
`define FMT(X) $sformatf("v=%0d", X)
`define ONE 1
`define TWO \
  2
`define WRAP(X) (X)
package p;
  class rep;
    function void say(int a);
      `MSG("P",
           `FMT(a),
           `ONE)
      a = a + 1;
      a = a + 2;
    endfunction
  endclass
endpackage
module top;
  int a, b, c;
  wire w;
  p::rep r;
  initial begin
    r = new;
    `MSG("A",
         `FMT(a),
         1)
    a = 1;
    b = 2;
    `MSG("B", `FMT(b), `ONE)
    c = 3;
    `MSG("C",
         `FMT(`WRAP(c)),
         `TWO)
    a = b + c;
    `MSG("D",
         "plain",
         4)
    b = a;
  end
  assign w = a[0];
endmodule
