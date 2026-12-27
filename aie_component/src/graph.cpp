#include <adf.h>
#include "graph.h"

using namespace adf;

my_graph mygraph;

#if defined(__AIESIM__) || defined(__X86SIM__)

int main(void) {
  mygraph.init();
  mygraph.run(128);
  mygraph.end();
  return 0;
}

#endif
