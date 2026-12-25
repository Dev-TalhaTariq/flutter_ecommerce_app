import { createHash } from 'node:crypto';
import { existsSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

import { applicationDefault, initializeApp } from 'firebase-admin/app';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';

const DEMO_SOURCE = 'demo_catalog_v1';
const FEATURED_COUNT = 6;
const PRODUCT_IMAGES = [
  ...Array.from(
    { length: 10 },
    (_, index) =>
      `assets/images/customer_app/products/main_products/featured-${index + 1}.png`,
  ),
  ...'abcdefg'.split('').map(
    (letter) =>
      `assets/images/customer_app/products/essential_oils/product-${letter}.png`,
  ),
];
const BUNDLE_IMAGES = [
  'assets/images/customer_app/bundles/bundle-1.png',
  'assets/images/customer_app/bundles/Bundle-2.png',
  'assets/images/customer_app/bundles/Bundle-3.png',
];
const __dirname = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.resolve(__dirname, '../..');

function printUsage() {
  console.log(`Seed a demo product catalog without deleting existing products.

Usage:
  npm run seed:products -- --project-id <firebase-project-id>
  npm run seed:products -- --project-id <firebase-project-id> --apply

Options:
  --project-id <id>          Firebase project to use (required)
  --apply                    Write the seed documents; default is dry-run
  --clear-existing-featured  Set existing non-seed featured products to false
  --help                     Show this help`);
}

function parseArgs(args) {
  const options = {
    apply: args.includes('--apply'),
    clearExistingFeatured: args.includes('--clear-existing-featured'),
    help: args.includes('--help'),
    projectId: null,
  };

  for (let index = 0; index < args.length; index++) {
    if (args[index] === '--project-id') {
      options.projectId = args[index + 1] ?? null;
      if (!options.projectId || options.projectId.startsWith('--')) {
        throw new Error('--project-id requires a project id value.');
      }
      index++;
    } else if (
      ![
        '--apply',
        '--clear-existing-featured',
        '--help',
      ].includes(args[index])
    ) {
      throw new Error(`Unknown option: ${args[index]}`);
    }
  }

  if (options.clearExistingFeatured && !options.apply) {
    throw new Error(
      '--clear-existing-featured only works together with --apply.',
    );
  }
  return options;
}

function normalizedCategoryName(value) {
  return value.trim().toLowerCase();
}

function categoryKey(category) {
  const slug = category
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '_')
    .replace(/^_+|_+$/g, '');
  const suffix = createHash('sha256')
    .update(category)
    .digest('hex')
    .slice(0, 8);
  return `${slug || 'category'}_${suffix}`;
}

function categoryProducts(category) {
  const normalized = normalizedCategoryName(category);

  if (normalized.includes('hair') || normalized.includes('scalp')) {
    return [
      {
        title: 'Root & Ritual Botanical Hair Oil',
        description:
          'A lightweight sample hair-oil listing with a simple botanical-care profile for a regular grooming routine.',
        howToUse:
          'Demo directions: apply a small amount to the scalp or hair lengths. Patch-test first and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: sunflower seed oil, jojoba oil, and botanical extracts. This is not a verified product label.',
      },
      {
        title: 'Meadowleaf Daily Scalp Serum',
        description:
          'A sample leave-in scalp-care listing with a light, non-greasy finish for a simple daily routine.',
        howToUse:
          'Demo directions: use sparingly on the scalp and follow the verified package directions. Patch-test before regular use.',
        ingredients:
          'Illustrative sample formula: aloe-based serum, plant-derived glycerin, and botanical extracts. This is not a verified product label.',
      },
      {
        title: 'Soft Roots Nourishing Hair Mask',
        description:
          'A sample rinse-out hair-care listing with a creamy texture for an occasional conditioning routine.',
        howToUse:
          'Demo directions: apply to damp hair, then rinse as directed on the verified package. Patch-test before regular use.',
        ingredients:
          'Illustrative sample formula: shea butter, plant oils, and botanical extracts. This is not a verified product label.',
      },
    ];
  }

  if (normalized.includes('skin') || normalized.includes('face')) {
    return [
      {
        title: 'Softleaf Botanical Moisture Balm',
        description:
          'A sample skin-care balm with a rich texture for a simple moisturizing routine.',
        howToUse:
          'Demo directions: apply a small amount to clean, dry skin. Patch-test first, avoid the eye area, and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: shea butter, sunflower seed oil, and botanical extracts. This is not a verified product label.',
      },
      {
        title: 'Willow & Sage Daily Skin Oil',
        description:
          'A sample lightweight body-oil listing designed to fit into an everyday personal-care routine.',
        howToUse:
          'Demo directions: smooth a small amount over clean skin. Patch-test first and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: jojoba oil, sunflower seed oil, and vitamin E. This is not a verified product label.',
      },
      {
        title: 'Gentle Botanical Body Cream',
        description:
          'A sample daily body-care cream with a soft botanical profile and a comfortable, easy-spread texture.',
        howToUse:
          'Demo directions: apply to clean, dry skin as needed. Patch-test first and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: shea butter, plant-derived glycerin, and botanical extracts. This is not a verified product label.',
      },
    ];
  }

  if (
    normalized.includes('joint') ||
    normalized.includes('muscle') ||
    normalized.includes('pain') ||
    normalized.includes('neuropathy') ||
    normalized.includes('sciatica')
  ) {
    return [
      {
        title: 'Cedar Grove Botanical Massage Oil',
        description:
          'A sample external-use massage oil listing with a smooth glide for a calm self-care massage routine. No treatment claims are made.',
        howToUse:
          'Demo directions: apply a small amount to skin and massage gently. For external use only; patch-test first and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: sunflower seed oil, sweet almond oil, and botanical extracts. This is not a verified product label.',
      },
      {
        title: 'Everyday Herbal Massage Balm',
        description:
          'A sample balm with a rich, easy-to-spread texture for an everyday massage routine. It is not presented as a medicine.',
        howToUse:
          'Demo directions: apply a small amount to skin and massage gently. For external use only; patch-test first and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: beeswax, shea butter, plant oils, and botanical extracts. This is not a verified product label.',
      },
      {
        title: 'Quiet Grove Comfort Oil',
        description:
          'A sample botanical body oil for a gentle massage routine, with neutral care-focused copy and no therapeutic claims.',
        howToUse:
          'Demo directions: apply a small amount to skin and massage gently. For external use only; patch-test first and follow the verified package directions.',
        ingredients:
          'Illustrative sample formula: jojoba oil, sunflower seed oil, and botanical extracts. This is not a verified product label.',
      },
    ];
  }

  return [
    {
      title: 'Willow & Sage Botanical Care Oil',
      description:
        `A sample personal-care oil listing for the ${category} range, with a simple botanical profile for an everyday care routine.`,
      howToUse:
        'Demo directions: apply a small amount as appropriate for the actual product. Confirm the product type and follow its verified package directions before use.',
      ingredients:
        'Illustrative sample formula: sunflower seed oil, jojoba oil, and botanical extracts. This is not a verified product label.',
    },
    {
      title: 'Meadowlight Daily Care Balm',
      description:
        `A sample balm listing for the ${category} range, written for a calm and straightforward personal-care routine.`,
      howToUse:
        'Demo directions: use as appropriate for the actual product. Confirm the product type and follow its verified package directions before use.',
      ingredients:
        'Illustrative sample formula: shea butter, plant oils, and botanical extracts. This is not a verified product label.',
    },
    {
      title: 'Golden Hour Botanical Blend',
      description:
        `A sample botanical-care listing for the ${category} range. The copy is illustrative and makes no health or treatment claims.`,
      howToUse:
        'Demo directions: confirm the product type, patch-test if used externally, and follow the verified package directions.',
      ingredients:
        'Illustrative sample formula: plant-derived oils and botanical extracts. This is not a verified product label.',
    },
  ];
}

function createProduct(category, template, index, size, availability, image) {
  const price = 850 + ((index * 175) % 1450);
  const discounted = index % 2 === 0;
  const oldPrice = discounted ? Math.ceil((price * 1.25) / 50) * 50 : null;

  return {
    title: `${template.title} - ${category} Collection`,
    description: `${template.description} Demo catalog content: verify all details against the actual product before customer-facing use.`,
    how_to_use: template.howToUse,
    ingredients: template.ingredients,
    category,
    availability,
    isBundle: false,
    isFeatured: index < FEATURED_COUNT,
    isDraft: false,
    size: [size],
    images: [image],
    additionalImages: [],
    price: [price],
    qty: [20 + (index % 5) * 5],
    oldPrice: [oldPrice],
    demoSeed: DEMO_SOURCE,
    createdAt: FieldValue.serverTimestamp(),
    updatedAt: FieldValue.serverTimestamp(),
  };
}

function createBundle(category, products, index, size, availability, image) {
  const included = products.slice(0, index % 2 === 0 ? 2 : 3);
  const includedNames = included.map((product) => product.data.title);
  const originalPrice = included.reduce(
    (total, product) => total + product.data.price[0],
    0,
  );
  const discounted = index % 2 === 0;
  const price = discounted
    ? Math.max(1, Math.round((originalPrice * 0.9) / 50) * 50)
    : originalPrice;
  const bundleTitle = `${category} Daily Care Set`;

  return {
    title: bundleTitle,
    description: `Demo bundle includes: ${includedNames.join(' + ')}. These sample products are grouped together in the ${category} category; verify contents and all details before customer-facing use.`,
    how_to_use:
      'Demo directions: use each item only as directed on its verified package. Replace this text with the actual instructions for every included product.',
    ingredients: `See the individual product listings for the illustrative sample ingredients. Included products: ${includedNames.join(', ')}.`,
    category,
    availability,
    isBundle: true,
    isFeatured: false,
    isDraft: false,
    size: [size],
    images: [image],
    additionalImages: [],
    price: [price],
    qty: [10],
    oldPrice: [discounted ? originalPrice : null],
    demoSeed: DEMO_SOURCE,
    bundleProducts: includedNames,
    createdAt: FieldValue.serverTimestamp(),
    updatedAt: FieldValue.serverTimestamp(),
  };
}

function assertAssetPathsExist() {
  for (const asset of [...PRODUCT_IMAGES, ...BUNDLE_IMAGES]) {
    if (!existsSync(path.join(repoRoot, asset))) {
      throw new Error(`Seed image asset does not exist: ${asset}`);
    }
  }
}

function buildSeedPlan(categories, sizes, availability) {
  const products = [];
  const productsByCategory = new Map();
  let imageIndex = 0;

  categories.forEach((category, categoryIndex) => {
    const templates = categoryProducts(category);
    const count = categoryIndex % 2 === 0 ? 2 : 3;
    const categoryProductsForSeed = [];

    for (let productIndex = 0; productIndex < count; productIndex++) {
      const globalIndex = products.length;
      const template = templates[productIndex];
      const size = sizes[globalIndex % sizes.length];
      const product = createProduct(
        category,
        template,
        globalIndex,
        size,
        availability,
        PRODUCT_IMAGES[imageIndex % PRODUCT_IMAGES.length],
      );
      imageIndex++;
      const documentId =
        `000_demo_catalog_v1_${categoryKey(category)}_product_${String(productIndex + 1).padStart(2, '0')}`;
      products.push({ documentId, data: product });
      categoryProductsForSeed.push({ documentId, data: product });
    }

    productsByCategory.set(category, categoryProductsForSeed);
  });

  if (products.length < FEATURED_COUNT) {
    throw new Error(
      `At least ${FEATURED_COUNT} products are needed to feature six. ` +
        `Found only ${products.length} across ${categories.length} categories.`,
    );
  }

  const bundles = categories.slice(0, BUNDLE_IMAGES.length).map(
    (category, index) => {
      const templates = productsByCategory.get(category);
      const data = createBundle(
        category,
        templates,
        index,
        sizes[index % sizes.length],
        availability,
        BUNDLE_IMAGES[index],
      );
      const documentId =
        `000_demo_catalog_v1_${categoryKey(category)}_bundle_01`;
      return { documentId, data };
    },
  );

  return { products, bundles };
}

function printPlan({
  projectId,
  categories,
  sizes,
  availability,
  plan,
  existingFeatured,
}) {
  const expectedFeaturedIds = new Set(
    plan.products
      .filter(({ data }) => data.isFeatured)
      .map(({ documentId }) => documentId),
  );
  const existingOutsideSeed = existingFeatured.filter(
    (document) => !expectedFeaturedIds.has(document.id),
  );

  console.log(`Firebase project: ${projectId}`);
  console.log(`Categories: ${categories.length}`);
  console.log(`Products: ${plan.products.length} (${FEATURED_COUNT} Featured)`);
  console.log(`Bundles: ${plan.bundles.length}`);
  console.log(`Size used: ${sizes.join(', ')}`);
  console.log(`Availability used: ${availability}`);
  console.log(`Firestore writes planned: ${plan.products.length + plan.bundles.length}`);

  for (const entry of plan.products) {
    console.log(
      `PRODUCT ${entry.data.isFeatured ? '[FEATURED]' : '[STORE]'} ` +
        `${entry.data.oldPrice[0] == null ? '[NO DISCOUNT]' : '[DISCOUNT]'} ` +
        `(${entry.data.category}) ${entry.data.title} - ${entry.documentId}`,
    );
  }
  for (const entry of plan.bundles) {
    console.log(
      `BUNDLE (${entry.data.category}) ${entry.data.title}: ` +
        `${entry.data.bundleProducts.join(' + ')} - ${entry.documentId}`,
    );
  }

  if (existingOutsideSeed.length > 0) {
    console.log(
      `Existing featured products to unfeature if explicitly requested: ${existingOutsideSeed.length}`,
    );
    console.warn(
      `\n${existingOutsideSeed.length} existing featured product(s) are outside this seed. ` +
        'Applying as-is would show more than six Featured products:',
    );
    for (const document of existingOutsideSeed) {
      console.warn(`  ${document.id}: ${document.data().title ?? '(untitled)'}`);
    }
    console.warn(
      'No existing products will be changed unless --clear-existing-featured is explicitly supplied.',
    );
  }

  return existingOutsideSeed;
}

async function commitWrites(db, writes) {
  for (let start = 0; start < writes.length; start += 450) {
    const batch = db.batch();
    for (const write of writes.slice(start, start + 450)) {
      if (write.merge) {
        batch.set(write.ref, write.data, { merge: true });
      } else {
        batch.set(write.ref, write.data);
      }
    }
    await batch.commit();
  }
}

async function main() {
  const options = parseArgs(process.argv.slice(2));
  if (options.help) {
    printUsage();
    return;
  }
  if (!options.projectId) {
    throw new Error('Pass --project-id <firebase-project-id>.');
  }
  if (!process.env.GOOGLE_APPLICATION_CREDENTIALS) {
    throw new Error(
      'Set GOOGLE_APPLICATION_CREDENTIALS to a local service-account JSON path. ' +
        'Keep that file outside the repository.',
    );
  }

  assertAssetPathsExist();

  const app = initializeApp({
    credential: applicationDefault(),
    projectId: options.projectId,
  });
  const db = getFirestore(app);

  try {
    const [categorySnapshot, sizeSnapshot, availabilitySnapshot] =
      await Promise.all([
        db.collection('categories').get(),
        db.collection('sizes').get(),
        db.collection('availability').get(),
      ]);

    const categories = [
      ...new Set(
        categorySnapshot.docs
          .map((document) => document.data().name?.toString().trim() ?? '')
          .filter(
            (name) =>
              name.length > 0 &&
              normalizedCategoryName(name) !== 'featured',
          ),
      ),
    ].sort((left, right) => left.localeCompare(right));
    const sizes = [
      ...new Set(
        sizeSnapshot.docs
          .map((document) => document.data().value?.toString().trim() ?? '')
          .filter((value) => value.length > 0),
      ),
    ];
    const availabilities = [
      ...new Set(
        availabilitySnapshot.docs
          .map(
            (document) =>
              document.data().status?.toString().trim() ?? '',
          )
          .filter((value) => value.length > 0),
      ),
    ];

    if (categories.length === 0) {
      throw new Error(
        'No valid categories found in Firestore collection "categories".',
      );
    }
    if (sizes.length === 0) {
      throw new Error(
        'No sizes found in Firestore collection "sizes"; add sizes before seeding.',
      );
    }
    if (availabilities.length === 0) {
      throw new Error(
        'No statuses found in Firestore collection "availability"; add one before seeding.',
      );
    }

    const availability =
      availabilities.find(
        (value) => value.toLowerCase() === 'in stock',
      ) ??
      availabilities.find((value) => value.toLowerCase() === 'available') ??
      availabilities[0];
    const plan = buildSeedPlan(categories, sizes, availability);
    const existingFeaturedSnapshot = await db
      .collection('products')
      .where('isFeatured', '==', true)
      .get();
    const existingOutsideSeed = printPlan({
      projectId: options.projectId,
      categories,
      sizes,
      availability,
      plan,
      existingFeatured: existingFeaturedSnapshot.docs,
    });

    if (!options.apply) {
      console.log('\nDry run only. Add --apply to write seed documents.');
      return;
    }
    if (existingOutsideSeed.length > 0 && !options.clearExistingFeatured) {
      throw new Error(
        'Seed not applied: existing Featured products would make the total exceed six. ' +
          'Review the listed records, then rerun with --clear-existing-featured to unfeature ' +
          'them without deleting them.',
      );
    }

    const writes = [];
    if (options.clearExistingFeatured) {
      for (const document of existingOutsideSeed) {
        writes.push({
          ref: document.ref,
          merge: true,
          data: {
            isFeatured: false,
            updatedAt: FieldValue.serverTimestamp(),
          },
        });
      }
    }
    for (const entry of [...plan.products, ...plan.bundles]) {
      writes.push({
        ref: db.collection('products').doc(entry.documentId),
        data: entry.data,
      });
    }

    await commitWrites(db, writes);
    console.log(
      `\nSeed complete: wrote ${plan.products.length} products and ` +
        `${plan.bundles.length} bundles. No products were deleted.`,
    );
  } finally {
    await app.delete();
  }
}

main().catch((error) => {
  console.error(`Product seed failed: ${error.message}`);
  process.exitCode = 1;
});
