// landing 877 z04: typedefs of a package, of a module and of a generate block as the type of nets, variables and ports
package pk;
  typedef logic [3:0] nib_t;
  typedef enum logic [1:0] {A, B, C} abc_t;
  typedef struct packed { nib_t hi; nib_t lo; } byte_t;
endpackage
module sub (input pk::nib_t i, output pk::byte_t o);
  typedef pk::abc_t local_t;
  local_t st;
  assign o = {i, i};
endmodule
module top ();
  import pk::*;
  typedef byte_t [1:0] pair_t;
  nib_t n;
  byte_t b;
  pair_t p;
  abc_t e;
  if (1) begin : g
    typedef logic [7:0] inner_t;
    inner_t v;
  end
  sub u (.i(n), .o(b));
endmodule
